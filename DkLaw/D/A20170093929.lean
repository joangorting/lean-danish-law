import DkLaw.Basic

namespace DkLaw.D.A20170093929
open DkLaw

def law : Law :=
  ⟨"A20170093929", "/eli/lta/2017/939", "LBKH",
   "Bekendtgørelse af lov om vederlag og pension m.v. for ministre", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 11, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"repealed", 0, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 7", "1", 6⟩, ⟨"§ 1, stk. 8", "1", 6⟩, ⟨"§ 1, stk. 9", "1", 6⟩, ⟨"§ 1, stk. 9", "1", 8⟩, ⟨"§ 1, stk. 10", "1", 6⟩, ⟨"§ 1, stk. 10", "1", 7⟩, ⟨"§ 1, stk. 10", "1", 8⟩, ⟨"§ 1, stk. 11", "1", 6⟩, ⟨"§ 1, stk. 11", "1", 7⟩, ⟨"§ 1, stk. 11", "1", 8⟩, ⟨"§ 1, stk. 11", "1", 9⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 2", "1", 3⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 4", "1", 1⟩, ⟨"§ 5, stk. 4", "1", 2⟩, ⟨"§ 5, stk. 4", "1", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 11", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170093929
