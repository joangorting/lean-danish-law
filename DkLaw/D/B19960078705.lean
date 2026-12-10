import DkLaw.Basic

namespace DkLaw.D.B19960078705
open DkLaw

def law : Law :=
  ⟨"B19960078705", "/eli/lta/1996/787", "BEKH",
   "Bekendtgørelse om ekspropriation til brug for redningsberedskabet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 8, stk. 3", "3", 1⟩, ⟨"§ 8, stk. 4", "51", 0⟩, ⟨"§ 8, stk. 4", "53", 0⟩, ⟨"§ 8, stk. 4", "55", 0⟩, ⟨"§ 8, stk. 4", "59", 0⟩, ⟨"§ 12", "7", 2⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 4", "§ 51", "missing_para"⟩, ⟨"§ 8, stk. 4", "§ 53", "missing_para"⟩, ⟨"§ 8, stk. 4", "§ 55", "missing_para"⟩, ⟨"§ 8, stk. 4", "§ 59", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960078705
