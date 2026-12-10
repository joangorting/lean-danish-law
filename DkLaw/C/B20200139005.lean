import DkLaw.Basic
import DkLaw.D.A20200005329
import DkLaw.D.A20260037929

namespace DkLaw.C.B20200139005
open DkLaw

def extRefs_A20200005329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200005329", "19", 2⟩]
def expectedExtFaults_A20200005329_0 : List ParaFault := []
theorem ext_verified_A20200005329_0 : checkExtParaRefsTo DkLaw.D.A20200005329.law extRefs_A20200005329_0 = expectedExtFaults_A20200005329_0 := by decide +kernel

def extRefs_A20260037929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260037929", "1", 1⟩]
def expectedExtFaults_A20260037929_0 : List ParaFault := []
theorem ext_verified_A20260037929_0 : checkExtParaRefsTo DkLaw.D.A20260037929.law extRefs_A20260037929_0 = expectedExtFaults_A20260037929_0 := by decide +kernel

end DkLaw.C.B20200139005
