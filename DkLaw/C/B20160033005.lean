import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.B20200060705
import DkLaw.D.B20240076005
import DkLaw.D.B20250144305

namespace DkLaw.C.B20160033005
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 12", "A20260043229", "10", 0⟩, ⟨"§ 29", "A20260043229", "348", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20200060705_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "B20200060705", "6", 0⟩]
def expectedExtFaults_B20200060705_0 : List ParaFault := []
theorem ext_verified_B20200060705_0 : checkExtParaRefsTo DkLaw.D.B20200060705.law extRefs_B20200060705_0 = expectedExtFaults_B20200060705_0 := by decide +kernel

def extRefs_B20240076005_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "B20240076005", "2", 1⟩]
def expectedExtFaults_B20240076005_0 : List ParaFault := []
theorem ext_verified_B20240076005_0 : checkExtParaRefsTo DkLaw.D.B20240076005.law extRefs_B20240076005_0 = expectedExtFaults_B20240076005_0 := by decide +kernel

def extRefs_B20250144305_0 : List ExtParaRef := [⟨"§ 1, stk. 6", "B20250144305", "3", 0⟩]
def expectedExtFaults_B20250144305_0 : List ParaFault := []
theorem ext_verified_B20250144305_0 : checkExtParaRefsTo DkLaw.D.B20250144305.law extRefs_B20250144305_0 = expectedExtFaults_B20250144305_0 := by decide +kernel

end DkLaw.C.B20160033005
