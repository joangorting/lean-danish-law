import DkLaw.Basic
import DkLaw.D.A20250153929
import DkLaw.D.A20260043229
import DkLaw.D.A20260046329

namespace DkLaw.C.B20240055805
open DkLaw

def extRefs_A20250153929_0 : List ExtParaRef := [⟨"§ 1", "A20250153929", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20250153929", "8 a", 6⟩, ⟨"Indledning (hjemmel)", "A20250153929", "22", 4⟩]
def expectedExtFaults_A20250153929_0 : List ParaFault := []
theorem ext_verified_A20250153929_0 : checkExtParaRefsTo DkLaw.D.A20250153929.law extRefs_A20250153929_0 = expectedExtFaults_A20250153929_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "71", 3⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 1", "A20260046329", "7", 0⟩, ⟨"§ 3", "A20260046329", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20260046329", "25", 3⟩, ⟨"Indledning (hjemmel)", "A20260046329", "152", 7⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20240055805
