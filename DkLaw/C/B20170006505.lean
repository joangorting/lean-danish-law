import DkLaw.Basic
import DkLaw.D.A20060022629
import DkLaw.D.A20060066729
import DkLaw.D.A20250174129

namespace DkLaw.C.B20170006505
open DkLaw

def extRefs_A20060022629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060022629", "7", 1⟩]
def expectedExtFaults_A20060022629_0 : List ParaFault := []
theorem ext_verified_A20060022629_0 : checkExtParaRefsTo DkLaw.D.A20060022629.law extRefs_A20060022629_0 = expectedExtFaults_A20060022629_0 := by decide +kernel

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060066729", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20060066729", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20060066729", "4", 4⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := []
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250174129", "61", 1⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B20170006505
