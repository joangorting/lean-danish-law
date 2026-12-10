import DkLaw.Basic
import DkLaw.D.A20160165830
import DkLaw.D.A20160171530
import DkLaw.D.A20250046830

namespace DkLaw.C.B20250155505
open DkLaw

def extRefs_A20160165830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160165830", "9", 2⟩]
def expectedExtFaults_A20160165830_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160165830 § 9, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20160165830_0 : checkExtParaRefsTo DkLaw.D.A20160165830.law extRefs_A20160165830_0 = expectedExtFaults_A20160165830_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160171530", "22", 2⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160171530 § 22, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20250046830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250046830", "12", 3⟩]
def expectedExtFaults_A20250046830_0 : List ParaFault := []
theorem ext_verified_A20250046830_0 : checkExtParaRefsTo DkLaw.D.A20250046830.law extRefs_A20250046830_0 = expectedExtFaults_A20250046830_0 := by decide +kernel

end DkLaw.C.B20250155505
