import DkLaw.Basic
import DkLaw.D.A20150109029
import DkLaw.D.A20250122129
import DkLaw.D.A20260020629
import DkLaw.D.A20260079329
import DkLaw.D.A20260080729
import DkLaw.D.A20260080829
import DkLaw.D.A20260097029

namespace DkLaw.C.B20260084505
open DkLaw

def extRefs_A20150109029_0 : List ExtParaRef := [⟨"§ 4", "A20150109029", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20150109029", "9", 7⟩]
def expectedExtFaults_A20150109029_0 : List ParaFault := []
theorem ext_verified_A20150109029_0 : checkExtParaRefsTo DkLaw.D.A20150109029.law extRefs_A20150109029_0 = expectedExtFaults_A20150109029_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 7", "A20250122129", "64", 1⟩, ⟨"Indledning (hjemmel)", "A20250122129", "64", 2⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 8", "A20260020629", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20260020629", "38", 2⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 3", "A20260079329", "109", 1⟩, ⟨"§ 3", "A20260079329", "109", 2⟩, ⟨"Indledning (hjemmel)", "A20260079329", "109", 6⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260079329 § 109, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 2", "A20260080729", "17", 6⟩, ⟨"Indledning (hjemmel)", "A20260080729", "17", 10⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260080729 § 17, stk. 10", "stk_out_of_range"⟩]
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1", "A20260080829", "47", 1⟩, ⟨"§ 1", "A20260080829", "74 l", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "47", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 l", 9⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260080829 § 47, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260080829 § 74 l, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 5", "A20260097029", "49 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260097029", "49 a", 2⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20260084505
