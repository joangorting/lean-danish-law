import DkLaw.Basic
import DkLaw.D.A20150109029
import DkLaw.D.A20170100229

namespace DkLaw.C.B20210011205
open DkLaw

def extRefs_A20150109029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20150109029", "8", 0⟩, ⟨"§ 1, stk. 1", "A20150109029", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20150109029", "9", 7⟩, ⟨"Indledning (hjemmel)", "A20150109029", "14", 3⟩]
def expectedExtFaults_A20150109029_0 : List ParaFault := []
theorem ext_verified_A20150109029_0 : checkExtParaRefsTo DkLaw.D.A20150109029.law extRefs_A20150109029_0 = expectedExtFaults_A20150109029_0 := by decide +kernel

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 11", "A20170100229", "8", 0⟩, ⟨"§ 11", "A20170100229", "2 b", 0⟩, ⟨"§ 11", "A20170100229", "2 a", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

end DkLaw.C.B20210011205
