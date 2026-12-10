import DkLaw.Basic

namespace DkLaw.D.B20230063605
open DkLaw

def law : Law :=
  ⟨"B20230063605", "/eli/lta/2023/636", "BEKH",
   "Bekendtgørelse om tilskud til ETCS-udrustning af godslokomotiver", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "2", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "8", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "17", 0⟩, ⟨"§ 10, stk. 2", "17", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 13", "17", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230063605
