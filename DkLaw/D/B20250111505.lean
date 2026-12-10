import DkLaw.Basic

namespace DkLaw.D.B20250111505
open DkLaw

def law : Law :=
  ⟨"B20250111505", "/eli/lta/2025/1115", "BEKH",
   "Bekendtgørelse om udbyderes pligt til at sikre sikkerhedsgodkendelse af medarbejdere og repræsentanter, der forestår kontakten til politiet ved indgreb i meddelelseshemmeligheden", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250111505
