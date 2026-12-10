import DkLaw.Basic
import DkLaw.D.A20200010829
import DkLaw.D.A20210006329
import DkLaw.D.A20240028029

namespace DkLaw.C.B20200107505
open DkLaw

def extRefs_A20200010829_0 : List ExtParaRef := [⟨"§ 5", "A20200010829", "17 b", 0⟩, ⟨"§ 5", "A20200010829", "15 d", 0⟩]
def expectedExtFaults_A20200010829_0 : List ParaFault := []
theorem ext_verified_A20200010829_0 : checkExtParaRefsTo DkLaw.D.A20200010829.law extRefs_A20200010829_0 = expectedExtFaults_A20200010829_0 := by decide +kernel

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1", "A20210006329", "23 a", 0⟩, ⟨"§ 1", "A20210006329", "23 b", 0⟩, ⟨"§ 3", "A20210006329", "23 a", 0⟩, ⟨"§ 6", "A20210006329", "23 b", 1⟩, ⟨"Indledning (hjemmel)", "A20210006329", "23 b", 4⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := [⟨"§ 1", "A20210006329 § 23 a", "repealed_para"⟩, ⟨"§ 3", "A20210006329 § 23 a", "repealed_para"⟩]
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 5", "A20240028029", "175", 0⟩, ⟨"§ 5", "A20240028029", "172", 0⟩, ⟨"§ 5", "A20240028029", "178", 0⟩, ⟨"§ 5", "A20240028029", "120", 1⟩, ⟨"§ 5", "A20240028029", "123", 3⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

end DkLaw.C.B20200107505
