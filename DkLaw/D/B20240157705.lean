import DkLaw.Basic

namespace DkLaw.D.B20240157705
open DkLaw

def law : Law :=
  ⟨"B20240157705", "/eli/lta/2024/1577", "BEKH",
   "Bekendtgørelse om opgørelse af kapitalgrundlag for gruppe 1- forsikringsselskaber m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "13", 0⟩, ⟨"§ 2, stk. 2", "7", 0⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 9, stk. 2", "4", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 13", "17", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 18", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240157705
