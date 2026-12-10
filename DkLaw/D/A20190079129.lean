import DkLaw.Basic

namespace DkLaw.D.A20190079129
open DkLaw

def law : Law :=
  ⟨"A20190079129", "/eli/lta/2019/791", "LBKH",
   "Bekendtgørelse af lov om befordringsrabat til studerende ved videregående uddannelser", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "1 a" ⟨"repealed", 0, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "4 a" ⟨"active", 3, []⟩ .leaf)) "4 b" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4 c" ⟨"active", 4, []⟩ .leaf) "4 d" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "5 a" ⟨"active", 5, []⟩ (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 7", "4", 6⟩, ⟨"§ 4 a, stk. 1", "1", 0⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 4 a, stk. 3", "4 a", 1⟩, ⟨"§ 4 b, stk. 1", "4 a", 0⟩, ⟨"§ 4 c, stk. 1", "4 b", 1⟩, ⟨"§ 4 c, stk. 2", "4 c", 1⟩, ⟨"§ 4 c, stk. 3", "4 b", 0⟩, ⟨"§ 4 d", "4 b", 1⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "4 a", 0⟩, ⟨"§ 5", "4 a", 2⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 5 a, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 1", "4 a", 1⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 3", "4 b", 1⟩, ⟨"§ 6, stk. 4", "4 c", 1⟩, ⟨"§ 7, stk. 2", "3", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190079129
