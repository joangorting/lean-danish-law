import DkLaw.Basic
import DkLaw.D.A20260038829
import DkLaw.D.A20260047029
import DkLaw.D.A20260070029

namespace DkLaw.C.B20200028205
open DkLaw

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"§ 3", "A20260038829", "1 b", 0⟩, ⟨"§ 7", "A20260038829", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20260038829", "4", 8⟩, ⟨"Indledning (hjemmel)", "A20260038829", "24", 4⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"§ 2", "A20260047029", "5 d", 0⟩, ⟨"§ 6", "A20260047029", "52", 2⟩, ⟨"Indledning (hjemmel)", "A20260047029", "7", 8⟩, ⟨"Indledning (hjemmel)", "A20260047029", "52", 3⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 1", "A20260070029", "7 a", 0⟩, ⟨"§ 4", "A20260070029", "9 f", 2⟩, ⟨"§ 5", "A20260070029", "9 f", 2⟩, ⟨"Indledning (hjemmel)", "A20260070029", "5", 13⟩, ⟨"Indledning (hjemmel)", "A20260070029", "9 f", 3⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20200028205
