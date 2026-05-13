
% (1) Minimize total price of the build
:~ chosen_cpu(C), cpu(C,_,_,_,Price,_).              [Price@1, C]
:~ chosen_gpu(G), gpu(G,_,_,_,Price).               [Price@1, G]
:~ chosen_motherboard(M), motherboard(M,_,_,_,_,_,Price,_,_). [Price@1, M]
:~ chosen_ram(R, N), ram(R,_,_,_,_,Price).             [Price@1, R * N]
:~ chosen_psu(P), psu(P,_,_,_,Price).               [Price@1, P]
:~ chosen_case(CA), pc_case(CA,_,_,_,Price).        [Price@1, CA]
:~ chosen_ssd(S), ssd(S,_,_,_,_,Price).             [Price@1, S]
