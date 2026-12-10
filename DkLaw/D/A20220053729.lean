import DkLaw.Basic

namespace DkLaw.D.A20220053729
open DkLaw

def law : Law :=
  ⟨"A20220053729", "/eli/lta/2022/537", "LBKH",
   "Bekendtgørelse af lov om erhvervsfaglig studentereksamen i forbindelse med erhvervsuddannelse (eux) m.v.", "EUX-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "3 a" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))) "4 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)) "8" ⟨"active", 1, []⟩ (.node (.node .leaf "8 a" ⟨"active", 3, []⟩ .leaf) "8 b" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3 a", "5", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "3 a", 0⟩, ⟨"§ 6, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "3 a", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "3 a", 0⟩, ⟨"§ 8 a, stk. 1", "3 a", 0⟩, ⟨"§ 8 a, stk. 2", "8 a", 1⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220053729
