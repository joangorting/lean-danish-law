import DkLaw.Basic

namespace DkLaw.D.B20240097105
open DkLaw

def law : Law :=
  ⟨"B20240097105", "/eli/lta/2024/971", "BEKH",
   "Bekendtgørelse om delegation til Styrelsen for Undervisning og Kvalitet og Styrelsen for It og Læring af adgangen til udstedelse af bekendtgørelser", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "31", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 31", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240097105
