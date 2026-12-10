import DkLaw.Basic
import DkLaw.D.B20140054205

namespace DkLaw.C.B20180141505
open DkLaw

def extRefs_B20140054205_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "B20140054205", "1", 0⟩, ⟨"§ 9, stk. 1", "B20140054205", "1", 0⟩, ⟨"§ 12, stk. 1", "B20140054205", "2", 0⟩, ⟨"§ 13, stk. 1", "B20140054205", "2", 0⟩, ⟨"§ 14, stk. 1", "B20140054205", "2", 0⟩, ⟨"§ 14, stk. 2", "B20140054205", "2", 0⟩]
def expectedExtFaults_B20140054205_0 : List ParaFault := []
theorem ext_verified_B20140054205_0 : checkExtParaRefsTo DkLaw.D.B20140054205.law extRefs_B20140054205_0 = expectedExtFaults_B20140054205_0 := by decide +kernel

end DkLaw.C.B20180141505
