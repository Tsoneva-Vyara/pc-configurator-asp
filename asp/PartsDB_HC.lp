
% cpu(ID, Name, Socket, TDP, Price, Brand)
1 { chosen_cpu(Cid) : cpu(Cid,_,_,_,_,_) } 1. 

% gpu(ID, Name, Brand, TDP, Price)
1 { chosen_gpu(Gid) : gpu(Gid,_,_,_,_) } 1.

% motherboard(ID, Name, Socket, RAMType, Size, RAMSlots, Price, Brand, SSDSlots, Extra)
1 { chosen_motherboard(Mid) : motherboard(Mid,_,_,_,_,_,_,_,_) } 1.

% ram(ID, Name, Type, Brand, Sticks, Price)
% Pick exactly one RAM ID, paired with a Quantity (N) of 1, 2, or 4
1 { chosen_ram(Rid, N) : ram(Rid,_,_,_,_,_), N=(1;2;4) } 1.

% psu(ID, Name, Brand, Watts, Price)
1 { chosen_psu(Pid) : psu(Pid,_,_,_,_) } 1.

% pc_case(ID, Name, Brand, Size, Price)
1 { chosen_case(PCid) : pc_case(PCid,_,_,_,_) } 1.

% ssd(ID, Name, Brand, CapacityGB, PCIeGen, Price)
1 { chosen_ssd(Sid) : ssd(Sid, _, _, _, _, _) } 1.


:- chosen_cpu(Cid), chosen_motherboard(Mid), cpu(Cid,_,Cslot,_,_,_), motherboard(Mid,_,Mcpu_slot,_,_,_,_,_,_), Cslot != Mcpu_slot.

:- chosen_motherboard(Mid), chosen_ram(Rid,_), motherboard(Mid,_,_,Mram_gen,_,_,_,_,_), ram(Rid,_,Rgen,_,_,_), Mram_gen!=Rgen.

:- chosen_ssd(Sid), chosen_motherboard(Mid), ssd(Sid, _, _, _, Sgen, _), motherboard(Mid,_,_,_,_,_,_,_,Mssd_gen), Mssd_gen<Sgen.

:- chosen_case(PCid), chosen_motherboard(Mid), pc_case(PCid, _, _, PCform_factor, _), motherboard(Mid, _, _, _, Msize, _, _, _, _), PCform_factor = matx, Msize = atx.

:- chosen_cpu(Cid), chosen_gpu(Gid), chosen_psu(Pid), cpu(Cid,_,_,Ctdp,_,_), gpu(Gid,_,_,Gtdp,_), psu(Pid,_,_,Pwatt,_), Pwatt<Ctdp+Gtdp+100. % , Pwatt>Ctdp+Gtdp+500.

:- chosen_motherboard(Mid), chosen_ram(Rid, N), motherboard(Mid, _, _, _, _, Mram_slots, _, _, _), ram(Rid, _, _, _, Rsticks, _), TotalSticks = N * Rsticks, TotalSticks > Mram_slots.

#show chosen_cpu/1.
#show chosen_gpu/1.
#show chosen_motherboard/1.
#show chosen_ram/2.
#show chosen_psu/1.
#show chosen_case/1.
#show chosen_ssd/1.

