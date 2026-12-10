import DkLaw.Basic

namespace DkLaw.D.B20240049405
open DkLaw

def law : Law :=
  ⟨"B20240049405", "/eli/lta/2024/494", "BEKH",
   "Bekendtgørelse om finansiering af visse erstatninger m.v., der udbetales af Arbejdsmarkedets Erhvervssikring efter lov om arbejdsskadesikring og lov om sikring mod følger af arbejdsskade", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 1", "2", 3⟩, ⟨"§ 1, stk. 1", "2", 4⟩, ⟨"§ 1, stk. 1", "3", 3⟩, ⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 4", "2", 4⟩, ⟨"§ 3, stk. 4", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240049405
