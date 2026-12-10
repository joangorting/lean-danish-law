import DkLaw.Basic

namespace DkLaw.D.B20230133705
open DkLaw

def law : Law :=
  ⟨"B20230133705", "/eli/lta/2023/1337", "BEKH",
   "Bekendtgørelse om særligt papir til brug for udførsel af levende dyr, fødevarer, foder, animalske biprodukter og heraf afledte produkter, avlsmateriale og fødevarekontaktmaterialer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 13, stk. 1", "2", 2⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230133705
