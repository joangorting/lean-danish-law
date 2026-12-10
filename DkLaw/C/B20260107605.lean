import DkLaw.Basic
import DkLaw.D.A20200128129
import DkLaw.D.A20210025629
import DkLaw.D.A20240057229
import DkLaw.D.A20250026529
import DkLaw.D.A20250124329
import DkLaw.D.A20260001329
import DkLaw.D.A20260054429
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260107605
open DkLaw

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20200128129", "2", 7⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

def extRefs_A20210025629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210025629", "1", 1⟩, ⟨"§ 2, stk. 1", "A20210025629", "9", 1⟩]
def expectedExtFaults_A20210025629_0 : List ParaFault := []
theorem ext_verified_A20210025629_0 : checkExtParaRefsTo DkLaw.D.A20210025629.law extRefs_A20210025629_0 = expectedExtFaults_A20210025629_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240057229", "47 a", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 3, stk. 3", "A20250026529", "16", 0⟩, ⟨"§ 12, stk. 4", "A20250026529", "16", 0⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250124329", "1", 5⟩, ⟨"§ 2, stk. 1", "A20250124329", "1", 6⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260001329", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260001329", "58", 0⟩, ⟨"Indledning (hjemmel)", "A20260001329", "59", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260054429", "4", 1⟩, ⟨"§ 2, stk. 2", "A20260054429", "4", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20260089629", "78", 7⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260107605
