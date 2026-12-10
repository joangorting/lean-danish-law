import DkLaw.Basic
import DkLaw.D.A20210216629
import DkLaw.D.A20220095829

namespace DkLaw.C.B20180086105
open DkLaw

def extRefs_A20210216629_0 : List ExtParaRef := [⟨"§ 1", "A20210216629", "10", 0⟩, ⟨"§ 1", "A20210216629", "11", 0⟩, ⟨"§ 1", "A20210216629", "12", 1⟩, ⟨"§ 1", "A20210216629", "13", 1⟩, ⟨"§ 1", "A20210216629", "13", 4⟩, ⟨"§ 1", "A20210216629", "13", 5⟩]
def expectedExtFaults_A20210216629_0 : List ParaFault := []
theorem ext_verified_A20210216629_0 : checkExtParaRefsTo DkLaw.D.A20210216629.law extRefs_A20210216629_0 = expectedExtFaults_A20210216629_0 := by decide +kernel

def extRefs_A20220095829_0 : List ExtParaRef := [⟨"§ 4", "A20220095829", "32", 0⟩, ⟨"§ 4", "A20220095829", "33", 1⟩, ⟨"§ 4", "A20220095829", "33", 2⟩, ⟨"§ 4", "A20220095829", "33", 3⟩, ⟨"§ 4", "A20220095829", "34", 1⟩, ⟨"§ 4", "A20220095829", "34", 2⟩, ⟨"§ 4", "A20220095829", "35", 0⟩, ⟨"§ 4", "A20220095829", "37", 0⟩, ⟨"§ 4", "A20220095829", "38", 1⟩, ⟨"§ 4", "A20220095829", "38", 2⟩, ⟨"§ 4", "A20220095829", "38", 3⟩, ⟨"§ 4", "A20220095829", "39", 0⟩, ⟨"§ 4", "A20220095829", "41", 0⟩, ⟨"§ 4", "A20220095829", "35", 2⟩]
def expectedExtFaults_A20220095829_0 : List ParaFault := [⟨"§ 4", "A20220095829 § 41", "repealed_para"⟩]
theorem ext_verified_A20220095829_0 : checkExtParaRefsTo DkLaw.D.A20220095829.law extRefs_A20220095829_0 = expectedExtFaults_A20220095829_0 := by decide +kernel

end DkLaw.C.B20180086105
