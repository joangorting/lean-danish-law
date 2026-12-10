import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129
import DkLaw.D.A20260079329
import DkLaw.D.A20260089629
import DkLaw.D.A20260097029

namespace DkLaw.C.B20250052905
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 12", "A20250125029", "5", 0⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260020729", "105", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 11, stk. 1", "A20260064129", "85", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260079329", "82", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260089629", "60", 2⟩, ⟨"§ 5, stk. 1", "A20260089629", "64", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "12", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "58", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260097029", "14 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20250052905
