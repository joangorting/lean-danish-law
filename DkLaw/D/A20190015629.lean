import DkLaw.Basic

namespace DkLaw.D.A20190015629
open DkLaw

def law : Law :=
  ⟨"A20190015629", "/eli/lta/2019/156", "LBKH",
   "Bekendtgørelse af lov om lige løn til mænd og kvinder", "Ligelønsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "1 a" ⟨"active", 7, []⟩ .leaf) "1 b" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "2 a" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "4 a" ⟨"active", 1, []⟩ .leaf))) "5" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "5 a" ⟨"active", 6, []⟩ .leaf) "5 b" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "6 a" ⟨"active", 1, []⟩ .leaf)) "6 b" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "5 a", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "5 a", 1⟩, ⟨"§ 3, stk. 1", "5 a", 2⟩, ⟨"§ 3, stk. 1", "5 b", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5 a, stk. 1", "5 a", 3⟩, ⟨"§ 5 a, stk. 2", "5 a", 3⟩, ⟨"§ 5 a, stk. 3", "5 a", 1⟩, ⟨"§ 5 a, stk. 3", "5 a", 2⟩, ⟨"§ 5 a, stk. 4", "5 a", 3⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 6 b, stk. 1", "5 a", 1⟩, ⟨"§ 6 b, stk. 1", "5 a", 2⟩, ⟨"§ 6 b, stk. 1", "5 a", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190015629
