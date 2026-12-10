import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260043329

namespace DkLaw.C.B20210270405
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250033129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20250033129", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20250033129", "55", 3⟩, ⟨"Indledning (hjemmel)", "A20250033129", "56", 2⟩, ⟨"Indledning (hjemmel)", "A20250033129", "57 a", 6⟩, ⟨"Indledning (hjemmel)", "A20250033129", "58 a", 9⟩, ⟨"Indledning (hjemmel)", "A20250033129", "367", 4⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043329", "46 a", 9⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20210270405
