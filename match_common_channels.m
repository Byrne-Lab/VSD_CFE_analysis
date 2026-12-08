
[file,location] = uigetfile('*.mat',"MultiSelect",'on');


channels = zeros(1,0);
disp(' ')
disp('reading')
for i=1:length(file)
    filenm = fullfile(location, file{i});
    props = load(filenm);
    idx = props.props.showidx;
    
    tch = length(props.props.ch);
    
    if length(idx)>tch-8
        warning('please see warning')
        answer = questdlg([filenm ' has ' num2str(length(idx)) ' channels of ' num2str(tch) ' shown.'], ...
                        'Do you want to continue?',...
                        'Continue', 'Cancel', 'Continue');
        switch answer
            case 'Continue'
            case {'Cancel',''}
                return;
        end
    end

    channels = [channels, idx];
    disp(filenm)
end

uchannels = unique(channels);

%%

rmv_chstring = 'DIGITAL-1';
rmv_chidx = [];

disp(' ')
disp('saving')
for i=1:length(file)
    filenm = fullfile(location, file{i});
    props = load(filenm);
    props = props.props;
    props.showidx = uchannels;
    props.showlist = props.ch(props.showidx);

    props.showidx(props.showlist==rmv_chstring) = [];
    props.showlist = props.ch(props.showidx);

    logch = false(size(props.ch));
    logch(uchannels) = true;
    props.hideidx = find(~logch);
    props.hidelist = props.ch(props.hideidx);

    save(filenm,'props')

    disp(filenm)
end