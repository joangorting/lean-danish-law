import DkLaw.Basic

namespace DkLaw.D.B20070026205
open DkLaw

def law : Law :=
  ⟨"B20070026205", "/eli/lta/2007/262", "BEKH",
   "Bekendtgørelse om karakterskala og anden bedømmelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 15", "14", 1⟩, ⟨"§ 18, stk. 2", "19", 0⟩, ⟨"§ 19, stk. 2", "17", 0⟩, ⟨"§ 19, stk. 2", "20", 2⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 1", "17", 2⟩, ⟨"§ 20, stk. 1", "18", 2⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 1", "25", 0⟩, ⟨"§ 24, stk. 1", "23", 3⟩, ⟨"§ 24, stk. 2", "23", 3⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25", "23", 3⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 26, stk. 1", "23", 3⟩, ⟨"§ 26, stk. 3", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070026205
