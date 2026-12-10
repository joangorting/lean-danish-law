import DkLaw.Basic

namespace DkLaw.D.B20070137105
open DkLaw

def law : Law :=
  ⟨"B20070137105", "/eli/lta/2007/1371", "BEKH",
   "Bekendtgørelse om Værnepligtsnævnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 3", "1", 2⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070137105
