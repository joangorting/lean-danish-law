import DkLaw.Basic

namespace DkLaw.D.A20140057929
open DkLaw

def law : Law :=
  ⟨"A20140057929", "/eli/lta/2014/579", "LBKH",
   "Bekendtgørelse af lov om vurdering af udenlandske uddannelseskvalifikationer m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"repealed", 0, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "2 a" ⟨"active", 6, []⟩ .leaf))) "2 b" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"repealed", 0, []⟩ (.node .leaf "5 a" ⟨"active", 8, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2 a", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2 a, stk. 3", "2 a", 1⟩, ⟨"§ 2 a, stk. 4", "11", 0⟩, ⟨"§ 2 a, stk. 5", "2 a", 3⟩, ⟨"§ 2 a, stk. 6", "2 a", 3⟩, ⟨"§ 2 a, stk. 6", "2 a", 5⟩, ⟨"§ 2 a, stk. 6", "2 a", 1⟩, ⟨"§ 2 b", "7", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 5", "2", 2⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 5 a, stk. 5", "5 a", 2⟩, ⟨"§ 5 a, stk. 5", "5 a", 3⟩, ⟨"§ 5 a, stk. 5", "5 a", 4⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "10", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 9", "2 b", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 9", "7", 1⟩, ⟨"§ 9", "8", 4⟩, ⟨"§ 11", "2 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140057929
