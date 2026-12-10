import DkLaw.Basic

namespace DkLaw.D.B20250151505
open DkLaw

def law : Law :=
  ⟨"B20250151505", "/eli/lta/2025/1515", "BEKH",
   "Bekendtgørelse om satser for vederlag m.v. til indsatte i institutioner under Danmarks Fængsler (2026)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "6", 1⟩, ⟨"§ 1", "9", 1⟩, ⟨"§ 1", "9", 2⟩, ⟨"§ 1", "10", 0⟩, ⟨"§ 1", "12", 1⟩, ⟨"§ 1", "20", 1⟩, ⟨"§ 1", "21", 1⟩, ⟨"§ 1", "21", 2⟩, ⟨"§ 1", "21", 3⟩, ⟨"§ 1", "27", 2⟩, ⟨"§ 1", "28", 2⟩, ⟨"§ 1", "29", 1⟩, ⟨"§ 1", "33", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 6", "missing_para"⟩, ⟨"§ 1", "§ 9", "missing_para"⟩, ⟨"§ 1", "§ 9", "missing_para"⟩, ⟨"§ 1", "§ 10", "missing_para"⟩, ⟨"§ 1", "§ 12", "missing_para"⟩, ⟨"§ 1", "§ 20", "missing_para"⟩, ⟨"§ 1", "§ 21", "missing_para"⟩, ⟨"§ 1", "§ 21", "missing_para"⟩, ⟨"§ 1", "§ 21", "missing_para"⟩, ⟨"§ 1", "§ 27", "missing_para"⟩, ⟨"§ 1", "§ 28", "missing_para"⟩, ⟨"§ 1", "§ 29", "missing_para"⟩, ⟨"§ 1", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250151505
