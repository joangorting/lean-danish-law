import DkLaw.Basic

namespace DkLaw.D.B20100109205
open DkLaw

def law : Law :=
  ⟨"B20100109205", "/eli/lta/2010/1092", "BEKH",
   "Bekendtgørelse for Færøerne om investeringsforeningers og specialforeningers anvendelse af afledte finansielle instrumenter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 5, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 4, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "17", 0⟩, ⟨"§ 1, stk. 1", "27", 0⟩, ⟨"§ 1, stk. 2", "16", 0⟩, ⟨"§ 1, stk. 2", "2", 2⟩, ⟨"§ 1, stk. 2", "17", 0⟩, ⟨"§ 1, stk. 2", "26", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 2", "2", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 4", "20", 3⟩, ⟨"§ 20, stk. 4", "19", 3⟩, ⟨"§ 22, stk. 2", "19", 3⟩, ⟨"§ 22, stk. 2", "20", 3⟩, ⟨"§ 23, stk. 4", "22", 0⟩, ⟨"§ 23, stk. 4", "24", 2⟩, ⟨"§ 23, stk. 4", "24", 3⟩, ⟨"§ 23, stk. 4", "24", 4⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 24, stk. 2", "23", 2⟩, ⟨"§ 24, stk. 2", "22", 0⟩, ⟨"§ 24, stk. 3", "23", 2⟩, ⟨"§ 24, stk. 3", "22", 1⟩, ⟨"§ 24, stk. 3", "22", 2⟩, ⟨"§ 24, stk. 4", "22", 1⟩, ⟨"§ 25", "26", 0⟩, ⟨"§ 26", "11", 3⟩, ⟨"§ 28", "1", 1⟩, ⟨"§ 28", "17", 0⟩, ⟨"§ 28", "22", 0⟩, ⟨"§ 28", "23", 2⟩, ⟨"§ 28", "24", 1⟩, ⟨"§ 28", "24", 2⟩, ⟨"§ 28", "24", 3⟩, ⟨"§ 28", "25", 0⟩, ⟨"§ 28", "27", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100109205
