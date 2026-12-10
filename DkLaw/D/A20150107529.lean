import DkLaw.Basic

namespace DkLaw.D.A20150107529
open DkLaw

def law : Law :=
  ⟨"A20150107529", "/eli/lta/2015/1075", "LBKH",
   "Bekendtgørelse for Grønland af lov om renter ved forsinket betaling m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf))) "6" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "8 a" ⟨"active", 2, []⟩ .leaf)) "9" ⟨"active", 1, []⟩ (.node (.node .leaf "9 a" ⟨"active", 4, []⟩ .leaf) "9 b" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "8", 0⟩, ⟨"§ 1, stk. 1", "8 a", 0⟩, ⟨"§ 1, stk. 2", "9 a", 0⟩, ⟨"§ 1, stk. 2", "9 b", 0⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 3", "9 a", 0⟩, ⟨"§ 1, stk. 3", "9 b", 0⟩, ⟨"§ 1, stk. 4", "9 a", 0⟩, ⟨"§ 1, stk. 4", "9 b", 0⟩, ⟨"§ 1, stk. 4", "7", 1⟩, ⟨"§ 1, stk. 4", "3", 0⟩, ⟨"§ 1, stk. 4", "5", 0⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 2", "1", 4⟩, ⟨"§ 3, stk. 5", "1", 4⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "1", 4⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "5", 1⟩, ⟨"§ 7, stk. 3", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 2", "3", 5⟩, ⟨"§ 8, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 2", "5", 3⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 8 a, stk. 1", "5", 1⟩, ⟨"§ 8 a, stk. 1", "5", 2⟩, ⟨"§ 9", "5", 1⟩, ⟨"§ 9", "5", 2⟩, ⟨"§ 9", "5", 3⟩, ⟨"§ 9 a, stk. 2", "7", 1⟩, ⟨"§ 9 a, stk. 3", "9 a", 1⟩, ⟨"§ 9 b, stk. 1", "9 b", 2⟩, ⟨"§ 9 b, stk. 1", "9 b", 3⟩, ⟨"§ 9 b, stk. 4", "7", 1⟩, ⟨"§ 9 b, stk. 4", "9 a", 1⟩, ⟨"§ 9 b, stk. 4", "9 a", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150107529
