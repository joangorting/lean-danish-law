import DkLaw.Basic
import DkLaw.D.A20150112329
import DkLaw.D.B20140054205

namespace DkLaw.C.B20170062605
open DkLaw

def extRefs_A20150112329_0 : List ExtParaRef := [⟨"§ 1", "A20150112329", "1", 0⟩, ⟨"§ 8, stk. 1", "A20150112329", "2 a", 3⟩, ⟨"§ 14, stk. 1", "A20150112329", "4 a", 1⟩, ⟨"Indledning (hjemmel)", "A20150112329", "4 a", 2⟩, ⟨"Indledning (hjemmel)", "A20150112329", "4 a", 3⟩, ⟨"Indledning (hjemmel)", "A20150112329", "4 b", 0⟩]
def expectedExtFaults_A20150112329_0 : List ParaFault := []
theorem ext_verified_A20150112329_0 : checkExtParaRefsTo DkLaw.D.A20150112329.law extRefs_A20150112329_0 = expectedExtFaults_A20150112329_0 := by decide +kernel

def extRefs_B20140054205_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20140054205", "1", 0⟩]
def expectedExtFaults_B20140054205_0 : List ParaFault := []
theorem ext_verified_B20140054205_0 : checkExtParaRefsTo DkLaw.D.B20140054205.law extRefs_B20140054205_0 = expectedExtFaults_B20140054205_0 := by decide +kernel

end DkLaw.C.B20170062605
