import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260038829
import DkLaw.D.A20260044029
import DkLaw.D.A20260065829
import DkLaw.D.A20260074729

namespace DkLaw.C.B20210236705
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "27", 1⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038829", "7", 0⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "35", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260065829", "25", 4⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260074729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260074729", "4", 3⟩]
def expectedExtFaults_A20260074729_0 : List ParaFault := []
theorem ext_verified_A20260074729_0 : checkExtParaRefsTo DkLaw.D.A20260074729.law extRefs_A20260074729_0 = expectedExtFaults_A20260074729_0 := by decide +kernel

end DkLaw.C.B20210236705
