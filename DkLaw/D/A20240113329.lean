import DkLaw.Basic

namespace DkLaw.D.A20240113329
open DkLaw

def law : Law :=
  ⟨"A20240113329", "/eli/lta/2024/1133", "LBKH",
   "Bekendtgørelse af lov om videregående kunstneriske uddannelsesinstitutioner under Kulturministeriet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ .leaf) "16" ⟨"active", 10, []⟩ (.node .leaf "16 a" ⟨"active", 1, []⟩ .leaf))) "16 b" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "16 c" ⟨"active", 2, []⟩ .leaf) "16 d" ⟨"active", 1, []⟩ .leaf) "16 e" ⟨"active", 1, []⟩ (.node .leaf "16 f" ⟨"active", 2, []⟩ .leaf)) "16 g" ⟨"active", 2, []⟩ (.node (.node .leaf "16 h" ⟨"active", 2, []⟩ .leaf) "16 i" ⟨"active", 1, []⟩ (.node .leaf "16 j" ⟨"active", 2, []⟩ .leaf)))) "16 k" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf))) "24" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 12, stk. 1", "7", 2⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 16, stk. 7", "16", 3⟩, ⟨"§ 16, stk. 8", "16", 3⟩, ⟨"§ 16, stk. 9", "16", 3⟩, ⟨"§ 16, stk. 10", "16", 5⟩, ⟨"§ 16 a", "16", 2⟩, ⟨"§ 16 a", "16", 0⟩, ⟨"§ 16 f, stk. 1", "16 h", 1⟩, ⟨"§ 16 h, stk. 1", "16 f", 0⟩, ⟨"§ 16 k, stk. 2", "5", 3⟩, ⟨"§ 24, stk. 2", "1", 0⟩, ⟨"§ 24, stk. 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240113329
