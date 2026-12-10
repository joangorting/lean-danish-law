import DkLaw.Basic

namespace DkLaw.D.B20240097005
open DkLaw

def law : Law :=
  ⟨"B20240097005", "/eli/lta/2024/970", "BEKH",
   "Bekendtgørelse om afskæring af klageadgang til ministeren for visse afgørelser truffet af Styrelsen for Undervisning og Kvalitet eller Styrelsen for It og Læring", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240097005
