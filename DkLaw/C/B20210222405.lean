import DkLaw.Basic
import DkLaw.D.A20190112129
import DkLaw.D.A20200218630

namespace DkLaw.C.B20210222405
open DkLaw

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190112129", "1", 4⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20200218630_0 : List ExtParaRef := [⟨"§ 1", "A20200218630", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20200218630", "14", 4⟩]
def expectedExtFaults_A20200218630_0 : List ParaFault := []
theorem ext_verified_A20200218630_0 : checkExtParaRefsTo DkLaw.D.A20200218630.law extRefs_A20200218630_0 = expectedExtFaults_A20200218630_0 := by decide +kernel

end DkLaw.C.B20210222405
