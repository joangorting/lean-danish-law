import DkLaw.Basic

namespace DkLaw.D.B20250109305
open DkLaw

def law : Law :=
  ⟨"B20250109305", "/eli/lta/2025/1093", "BEKH",
   "Bekendtgørelse om restudbetaling af 20-årige tilsagn om tilskud til fremme af bæredygtig skovdrift eller tilskud til skov med biodiversitetsformål for så vidt angår bevaring af gamle træer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250109305
