import DkLaw.Basic
import DkLaw.D.A20130060330
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20150041405
open DkLaw

def extRefs_A20130060330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130060330", "5", 2⟩]
def expectedExtFaults_A20130060330_0 : List ParaFault := []
theorem ext_verified_A20130060330_0 : checkExtParaRefsTo DkLaw.D.A20130060330.law extRefs_A20130060330_0 = expectedExtFaults_A20130060330_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "997", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "997", 3⟩, ⟨"Indledning (hjemmel)", "A20250129829", "1013", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250129829 § 1013, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20150041405
