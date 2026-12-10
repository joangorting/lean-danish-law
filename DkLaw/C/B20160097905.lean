import DkLaw.Basic
import DkLaw.D.A20260045329
import DkLaw.D.A20260066229
import DkLaw.D.A20260089629
import DkLaw.D.A20260095329

namespace DkLaw.C.B20160097905
open DkLaw

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 1", "A20260045329", "15 d", 0⟩, ⟨"§ 3, stk. 1", "A20260045329", "10", 0⟩, ⟨"§ 4, stk. 1", "A20260045329", "15 d", 6⟩, ⟨"§ 5", "A20260045329", "15 d", 1⟩, ⟨"§ 6, stk. 1", "A20260045329", "15 d", 4⟩, ⟨"§ 6, stk. 3", "A20260045329", "16", 7⟩, ⟨"§ 9", "A20260045329", "15 d", 7⟩, ⟨"§ 11, stk. 1", "A20260045329", "15 d", 5⟩, ⟨"§ 12", "A20260045329", "15 d", 8⟩, ⟨"§ 13, stk. 2", "A20260045329", "15 d", 9⟩, ⟨"Indledning (hjemmel)", "A20260045329", "15 d", 10⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20260066229", "28", 0⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20260089629", "59", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260095329", "8", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20160097905
