import DkLaw.Basic

namespace DkLaw.D.B19930030205
open DkLaw

def law : Law :=
  ⟨"B19930030205", "/eli/lta/1993/302", "BEKH",
   "Bekendtgørelse om arbejde med kodenummererede produkter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 2", "11", 0⟩, ⟨"§ 22, stk. 2", "13", 0⟩, ⟨"§ 22, stk. 2", "14", 0⟩, ⟨"§ 22, stk. 2", "17", 0⟩, ⟨"§ 22, stk. 2", "19", 0⟩, ⟨"§ 22, stk. 2", "20", 0⟩, ⟨"§ 24, stk. 1", "6", 0⟩, ⟨"§ 24, stk. 1", "10", 0⟩, ⟨"§ 24, stk. 1", "11", 1⟩, ⟨"§ 24, stk. 1", "12", 1⟩, ⟨"§ 24, stk. 1", "13", 0⟩, ⟨"§ 24, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 2", "6", 0⟩, ⟨"§ 24, stk. 2", "10", 0⟩, ⟨"§ 24, stk. 2", "11", 1⟩, ⟨"§ 24, stk. 2", "13", 0⟩, ⟨"§ 24, stk. 2", "20", 0⟩, ⟨"§ 27", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19930030205
