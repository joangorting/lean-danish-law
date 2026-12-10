import DkLaw.Basic

namespace DkLaw.D.A20230105229
open DkLaw

def law : Law :=
  ⟨"A20230105229", "/eli/lta/2023/1052", "LBKH",
   "Bekendtgørelse af lov om gødning og jordforbedringsmidler m.v.", "Gødningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "10 a" ⟨"active", 2, []⟩ (.node (.node .leaf "11" ⟨"active", 4, []⟩ .leaf) "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "6 a" ⟨"active", 1, []⟩ .leaf)) "6 b" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ (.node .leaf "9 a" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 6 b, stk. 1", "6 a", 0⟩, ⟨"§ 6 b, stk. 2", "6 b", 1⟩, ⟨"§ 6 b, stk. 3", "6 b", 2⟩, ⟨"§ 6 b, stk. 4", "6 b", 1⟩, ⟨"§ 6 b, stk. 5", "6 b", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 1", "5", 1⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "6 a", 0⟩, ⟨"§ 13, stk. 1", "11", 3⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230105229
