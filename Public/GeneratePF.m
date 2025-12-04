function PF = GeneratePF(Problem,ft,nt,maxgen,preEvolution)

    switch Problem

        % -------------------------- DF -----------------------------------
        case 'DF1'
            PF = DF1.PF(ft,nt,maxgen,preEvolution);
        case 'DF2'
            PF = DF2.PF(ft,nt,maxgen,preEvolution);
        case 'DF3'
            PF = DF3.PF(ft,nt,maxgen,preEvolution);
        case 'DF4'
            PF = DF4.PF(ft,nt,maxgen,preEvolution);
        case 'DF5'
            PF = DF5.PF(ft,nt,maxgen,preEvolution);
        case 'DF6'
            PF = DF6.PF(ft,nt,maxgen,preEvolution);
        case 'DF7'
            PF = DF7.PF(ft,nt,maxgen,preEvolution);
        case 'DF8'
            PF = DF8.PF(ft,nt,maxgen,preEvolution);
        case 'DF9'
            PF = DF9.PF(ft,nt,maxgen,preEvolution);
        case 'DF10'
            PF = DF10.PF(ft,nt,maxgen,preEvolution);
        case 'DF11'
            PF = DF11.PF(ft,nt,maxgen,preEvolution);
        case 'DF12'
            PF = DF12.PF(ft,nt,maxgen,preEvolution);
        case 'DF13'
            PF = DF13.PF(ft,nt,maxgen,preEvolution);
        case 'DF14'
            PF = DF14.PF(ft,nt,maxgen,preEvolution);
    end
end