import DkLaw.Basic
import DkLaw.D.A20010024730
import DkLaw.D.A20240039629
import DkLaw.D.A20260038329

namespace DkLaw.C.B20250062405
open DkLaw

def extRefs_A20010024730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20010024730", "1", 0⟩]
def expectedExtFaults_A20010024730_0 : List ParaFault := []
theorem ext_verified_A20010024730_0 : checkExtParaRefsTo DkLaw.D.A20010024730.law extRefs_A20010024730_0 = expectedExtFaults_A20010024730_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039629", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20240039629", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20240039629", "30", 0⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038329", "2", 9⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 10⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 11⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "18", 2⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

end DkLaw.C.B20250062405
