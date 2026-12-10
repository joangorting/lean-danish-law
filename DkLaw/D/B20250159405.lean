import DkLaw.Basic

namespace DkLaw.D.B20250159405
open DkLaw

def law : Law :=
  ⟨"B20250159405", "/eli/lta/2025/1594", "BEKH",
   "Bekendtgørelse om modtagelse og transport af patienter til behandling i Danmark fra lande, der befinder sig i en humanitær krisesituation", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250159405
