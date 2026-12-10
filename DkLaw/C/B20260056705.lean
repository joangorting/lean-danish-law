import DkLaw.Basic
import DkLaw.D.A20160165830
import DkLaw.D.A20160171530
import DkLaw.D.A20250046830

namespace DkLaw.C.B20260056705
open DkLaw

def extRefs_A20160165830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160165830", "4 a", 3⟩]
def expectedExtFaults_A20160165830_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160165830 § 4 a", "missing_para"⟩]
theorem ext_verified_A20160165830_0 : checkExtParaRefsTo DkLaw.D.A20160165830.law extRefs_A20160165830_0 = expectedExtFaults_A20160165830_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160171530", "11", 3⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160171530 § 11, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20250046830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250046830", "10", 2⟩]
def expectedExtFaults_A20250046830_0 : List ParaFault := []
theorem ext_verified_A20250046830_0 : checkExtParaRefsTo DkLaw.D.A20250046830.law extRefs_A20250046830_0 = expectedExtFaults_A20250046830_0 := by decide +kernel

end DkLaw.C.B20260056705
