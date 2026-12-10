import DkLaw.Basic

namespace DkLaw.D.B20260108705
open DkLaw

def law : Law :=
  ⟨"B20260108705", "/eli/lta/2026/1087", "BEKH",
   "Bekendtgørelse om satser for vederlag m.v. til indsatte i Grønlands Fængslers institutioner (2027)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 2", "6", 1⟩, ⟨"§ 2", "6", 2⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 2", "9", 1⟩, ⟨"§ 2", "10", 1⟩, ⟨"§ 2", "16", 1⟩, ⟨"§ 2", "17", 1⟩, ⟨"§ 2", "17", 2⟩, ⟨"§ 2", "17", 3⟩, ⟨"§ 2", "18", 2⟩, ⟨"§ 2", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 6", "missing_para"⟩, ⟨"§ 2", "§ 6", "missing_para"⟩, ⟨"§ 2", "§ 7", "missing_para"⟩, ⟨"§ 2", "§ 8", "missing_para"⟩, ⟨"§ 2", "§ 9", "missing_para"⟩, ⟨"§ 2", "§ 10", "missing_para"⟩, ⟨"§ 2", "§ 16", "missing_para"⟩, ⟨"§ 2", "§ 17", "missing_para"⟩, ⟨"§ 2", "§ 17", "missing_para"⟩, ⟨"§ 2", "§ 17", "missing_para"⟩, ⟨"§ 2", "§ 18", "missing_para"⟩, ⟨"§ 2", "§ 19", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260108705
