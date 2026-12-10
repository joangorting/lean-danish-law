import DkLaw.Basic
import DkLaw.D.A20240124329
import DkLaw.D.A20250105929
import DkLaw.D.A20260043329

namespace DkLaw.C.B20250116005
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 46, stk. 1", "A20240124329", "2", 0⟩, ⟨"§ 46, stk. 1", "A20240124329", "5", 0⟩, ⟨"§ 46, stk. 1", "A20240124329", "51", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 120, stk. 1", "A20250105929", "58", 0⟩, ⟨"§ 121", "A20250105929", "60", 0⟩, ⟨"§ 121", "A20250105929", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20250105929", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "23", 2⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "52", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "59", 2⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 51, stk. 3", "A20260043329", "2", 9⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := [⟨"§ 51, stk. 3", "A20260043329 § 2, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20250116005
