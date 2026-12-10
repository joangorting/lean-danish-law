import DkLaw.Basic

namespace DkLaw.D.B19910024305
open DkLaw

def law : Law :=
  ⟨"B19910024305", "/eli/lta/1991/243", "BEKH",
   "Bekendtgørelse om tilskud til jordbrugsdrift i miljøfølsomme områder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 7", "11", 1⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "15", 0⟩, ⟨"§ 9, stk. 2", "17", 0⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 21", "18", 0⟩, ⟨"§ 21", "19", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910024305
