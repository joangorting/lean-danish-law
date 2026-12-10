import DkLaw.Basic

namespace DkLaw.D.A20170119629
open DkLaw

def law : Law :=
  ⟨"A20170119629", "/eli/lta/2017/1196", "LBKH",
   "Bekendtgørelse for Færøerne af lov om pas til danske statsborgere m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "4 a" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4 b" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "2", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4 a, stk. 1", "4 b", 0⟩, ⟨"§ 4 a, stk. 1", "4 a", 2⟩, ⟨"§ 4 a, stk. 1", "4 a", 3⟩, ⟨"§ 4 a, stk. 1", "4 a", 4⟩, ⟨"§ 4 a, stk. 1", "4 a", 5⟩, ⟨"§ 4 a, stk. 1", "4 a", 6⟩, ⟨"§ 4 b, stk. 2", "4 b", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170119629
