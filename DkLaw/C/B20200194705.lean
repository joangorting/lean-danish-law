import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260038829
import DkLaw.D.A20260044029
import DkLaw.D.A20260047029
import DkLaw.D.A20260065829
import DkLaw.D.A20260070029

namespace DkLaw.C.B20200194705
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "44", 3⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038829", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20260038829", "13 a", 4⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "18 a", 3⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260047029", "25", 6⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260065829", "40", 2⟩, ⟨"Indledning (hjemmel)", "A20260065829", "41", 4⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260070029", "11", 2⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20200194705
