import DkLaw.Basic

namespace DkLaw.D.B20190123405
open DkLaw

def law : Law :=
  ⟨"B20190123405", "/eli/lta/2019/1234", "BEKH",
   "Bekendtgørelse om gravpladser for selskabsdyr og heste og nedgravning heraf på privat grund", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "9", 3⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "6", 5⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190123405
