import DkLaw.Basic

namespace DkLaw.D.B20180046305
open DkLaw

def law : Law :=
  ⟨"B20180046305", "/eli/lta/2018/463", "BEKH",
   "Bekendtgørelse om en særlig ansvarsgrænse for skibe under 300 tons for andre krav end krav, der følger af personskader eller dødsfald", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "175", 2⟩, ⟨"§ 1, stk. 1", "175", 3⟩, ⟨"§ 1, stk. 1", "175", 4⟩, ⟨"§ 1, stk. 2", "175", 2⟩, ⟨"§ 1, stk. 2", "175", 3⟩, ⟨"§ 1, stk. 2", "175", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 175", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 175", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 175", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 175", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 175", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 175", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180046305
