import DkLaw.Basic

namespace DkLaw.D.A20150116829
open DkLaw

def law : Law :=
  ⟨"A20150116829", "/eli/lta/2015/1168", "LBKH",
   "Bekendtgørelse af lov om fremme af integritet i idrætten", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "10 a" ⟨"active", 1, []⟩ (.node .leaf "10 b" ⟨"active", 3, []⟩ .leaf)) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"repealed", 0, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)) "8" ⟨"active", 2, []⟩ (.node (.node .leaf "9" ⟨"active", 3, []⟩ .leaf) "9 a" ⟨"active", 3, []⟩ (.node .leaf "9 b" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9 a, stk. 1", "9", 0⟩, ⟨"§ 9 a, stk. 3", "9 a", 1⟩, ⟨"§ 9 b, stk. 2", "8", 0⟩, ⟨"§ 9 b, stk. 2", "9", 0⟩, ⟨"§ 9 b, stk. 3", "9 b", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150116829
