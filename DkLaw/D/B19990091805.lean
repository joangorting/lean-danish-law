import DkLaw.Basic

namespace DkLaw.D.B19990091805
open DkLaw

def law : Law :=
  ⟨"B19990091805", "/eli/lta/1999/918", "BEKH",
   "Bekendtgørelse om drift og tilsyn med boliger og hjem for gamle, syge og svagelige samt lette kollektivboliger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 6, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 16, stk. 2", "5", 1⟩, ⟨"§ 16, stk. 3", "7", 1⟩, ⟨"§ 16, stk. 3", "7", 2⟩, ⟨"§ 16, stk. 3", "5", 2⟩, ⟨"§ 18, stk. 1", "7", 4⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 2", "9", 3⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 25, stk. 1", "23", 1⟩, ⟨"§ 25, stk. 1", "23", 2⟩, ⟨"§ 26, stk. 3", "19", 1⟩, ⟨"§ 26, stk. 3", "23", 0⟩, ⟨"§ 26, stk. 5", "26", 1⟩, ⟨"§ 26, stk. 5", "26", 2⟩, ⟨"§ 26, stk. 5", "26", 3⟩, ⟨"§ 26, stk. 5", "26", 4⟩, ⟨"§ 28, stk. 2", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990091805
