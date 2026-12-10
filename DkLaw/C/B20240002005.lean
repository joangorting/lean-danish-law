import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20160165830
import DkLaw.D.A20250129429

namespace DkLaw.C.B20240002005
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 9", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20160165830_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20160165830", "10", 1⟩, ⟨"§ 3, stk. 2", "A20160165830", "4", 0⟩, ⟨"§ 4, stk. 1", "A20160165830", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20160165830", "9", 0⟩]
def expectedExtFaults_A20160165830_0 : List ParaFault := []
theorem ext_verified_A20160165830_0 : checkExtParaRefsTo DkLaw.D.A20160165830.law extRefs_A20160165830_0 = expectedExtFaults_A20160165830_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 9", "A20250129429", "152", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20240002005
